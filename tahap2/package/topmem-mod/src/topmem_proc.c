#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/proc_fs.h>
#include <linux/seq_file.h>
#include <linux/sched/signal.h>
#include <linux/mm.h>
#include <linux/slab.h>
#include <linux/sysinfo.h>

#define PROC_NAME "topmem_rescue"
#define GROUP_TOKEN "Kelompok1-IK25A-001"

static int top_n = 5;
module_param(top_n, int, 0644);
MODULE_PARM_DESC(top_n, "Jumlah proses dengan pemakaian memori terbesar");

struct proc_mem_info {
    pid_t pid;
    char comm[TASK_COMM_LEN];
    unsigned long rss_kb;
};

static int topmem_show(struct seq_file *m, void *v)
{
    struct task_struct *task;
    struct proc_mem_info *list;
    struct sysinfo si;
    unsigned long total_ram_kb, free_ram_kb, max_rss = 1;
    int count = 0, max_procs = 256, i, j, limit;

    list = kmalloc_array(max_procs, sizeof(struct proc_mem_info), GFP_KERNEL);
    if (!list)
        return -ENOMEM;

    si_meminfo(&si);
    total_ram_kb = (si.totalram * si.mem_unit) / 1024;
    free_ram_kb  = (si.freeram * si.mem_unit) / 1024;

    rcu_read_lock();
    for_each_process(task) {
        if (task->mm && count < max_procs) {
            list[count].pid = task->pid;
            get_task_comm(list[count].comm, task);
            list[count].rss_kb = (get_mm_rss(task->mm) * PAGE_SIZE) / 1024;
            count++;
        }
    }
    rcu_read_unlock();

    for (i = 0; i < count - 1; i++) {
        for (j = 0; j < count - i - 1; j++) {
            if (list[j].rss_kb < list[j + 1].rss_kb) {
                struct proc_mem_info tmp = list[j];
                list[j] = list[j + 1];
                list[j + 1] = tmp;
            }
        }
    }

    if (count > 0 && list[0].rss_kb > 0)
        max_rss = list[0].rss_kb;

    seq_printf(m, "\033[1;36m╔════════════════════════════════════════════════════════════════════════╗\033[0m\n");
    seq_printf(m, "\033[1;36m║\033[0m  \033[1;32m⚡ RESCUE-OS KERNEL /PROC MEMORY MONITOR (ARM64)\033[0m                      \033[1;36m║\033[0m\n");
    seq_printf(m, "\033[1;36m║\033[0m  \033[1;37mTOKEN KELOMPOK :\033[0m \033[1;5;33;41m ★ %s ★ \033[0m  \033[1;35m[TOP %d PROCESS]\033[0m        \033[1;36m║\033[0m\n", GROUP_TOKEN, top_n);
    seq_printf(m, "\033[1;36m╠────────────────────────────────────────────────────────────────────────╣\033[0m\n");
    seq_printf(m, "\033[1;36m║\033[0m  \033[1;33mTotal RAM:\033[0m %-8lu KB | \033[1;32mFree RAM:\033[0m %-8lu KB | \033[1;36mAktif:\033[0m %-3d proses  \033[1;36m║\033[0m\n",
               total_ram_kb, free_ram_kb, count);
    seq_printf(m, "\033[1;36m╠══════╦════════╦══════════════════════╦════════════╦════════════════════╣\033[0m\n");
    seq_printf(m, "\033[1;36m║\033[0m \033[1;37mRANK\033[0m \033[1;36m║\033[0m \033[1;37mPID\033[0m    \033[1;36m║\033[0m \033[1;37mNAMA PROSES\033[0m          \033[1;36m║\033[0m \033[1;37mRSS (KB)\033[0m   \033[1;36m║\033[0m \033[1;37mGRAFIK BEBAN RAM\033[0m   \033[1;36m║\033[0m\n");
    seq_printf(m, "\033[1;36m╠══════╬════════╬══════════════════════╬════════════╬════════════════════╣\033[0m\n");

    limit = (count < top_n) ? count : top_n;
    for (i = 0; i < limit; i++) {
        char bar[19];
        int filled = (list[i].rss_kb * 18) / max_rss;
        const char *row_color = (i == 0) ? "\033[1;31m" : ((i == 1) ? "\033[1;33m" : "\033[1;32m");
        int b;

        if (filled < 1 && list[i].rss_kb > 0)
            filled = 1;
        for (b = 0; b < 18; b++)
            bar[b] = (b < filled) ? '#' : '.';
        bar[18] = '\0';

        seq_printf(m, "\033[1;36m║\033[0m %s#%-3d\033[0m \033[1;36m║\033[0m %-6d \033[1;36m║\033[0m %s%-20s\033[0m \033[1;36m║\033[0m %-10lu \033[1;36m║\033[0m %s%s\033[0m \033[1;36m║\033[0m\n",
                   row_color, i + 1, list[i].pid, row_color, list[i].comm,
                   list[i].rss_kb, row_color, bar);
    }

    seq_printf(m, "\033[1;36m╚══════╩════════╩══════════════════════╩════════════╩════════════════════╝\033[0m\n");

    kfree(list);
    return 0;
}

static int topmem_open(struct inode *inode, struct file *file)
{
    return single_open(file, topmem_show, NULL);
}

static const struct proc_ops topmem_fops = {
    .proc_open    = topmem_open,
    .proc_read    = seq_read,
    .proc_lseek   = seq_lseek,
    .proc_release = single_release,
};

static int __init topmem_init(void)
{
    if (!proc_create(PROC_NAME, 0444, NULL, &topmem_fops))
        return -ENOMEM;
    pr_info("\033[1;32m[topmem_rescue]\033[0m Modul dimuat (\033[1;33m%s\033[0m) -> /proc/%s\n", GROUP_TOKEN, PROC_NAME);
    return 0;
}

static void __exit topmem_exit(void)
{
    remove_proc_entry(PROC_NAME, NULL);
    pr_info("\033[1;31m[topmem_rescue]\033[0m Modul dilepas (%s)\n", GROUP_TOKEN);
}

module_init(topmem_init);
module_exit(topmem_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("Kelompok 4 - RescueOS");
MODULE_DESCRIPTION("Modul /proc N proses dengan memori terbesar (Cyber-HUD)");
