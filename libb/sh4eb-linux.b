// getmchar(addr)
getmchar __asm__( "mov.b @r4, r0", "rts", "nop" );
// setmchar(addr, val)
setmchar __asm__( "mov.b r5, @r4", "rts", "nop" );


// Regular libb functions
char(string, idx)
{
	return (getmchar(string + idx));
}
lchar(string, i, ch) {
	setmchar(string + i, ch);
}

// Intrisic maths (division/modulo)
// Division routine taken from shared-ptr.com/sh_insns.html
intrisic_div __asm__ (
	"mov r4, r2",
	"mov r5, r0",
	"mov     r2,r3",
	"rotcl   r3",
	"subc    r1,r1",
	"mov      0,r3",
	"subc    r3,r2",
	"div0s   r0,r1",

	// WOE! DIVISION! (fun SuperH hjinks)
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",
	"rotcl   r2", "div1    r0, r1", "rotcl   r2", "div1    r0, r1",

	"rotcl   r2",
	"addc    r3,r2",

	"rts",
	"mov r2, r0"
);
intrisic_mod (a, b) {
	auto q;
	q = intrisic_div(a, b);
	return (a - (b * q));
}
