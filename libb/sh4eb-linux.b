start () {
	main(0,0);
	__asm__ (
		"mov 0, r4",
		"mov 1, r3",
		"trapa 31"
	);

}
