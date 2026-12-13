#include <linux/init.h>
#include <linux/module.h>

static int __init my_init(void)
{
	printk("init from module\n");
	return 0;
}

static void __exit my_exit(void)
{
	printk("exit from module\n");
}

module_init(my_init);
module_exit(my_exit);

MODULE_AUTHOR("André Sciarra Gonçalves <andrescgoncalves@gmail.com>");
MODULE_DESCRIPTION("A simple hello world module");
MODULE_LICENSE("GPL");
