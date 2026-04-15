module mux2_1
	(
		input logic a, b, sel,
		output logic f, la, lb, lf
	
	);
	
	logic n_sel, f1, f2;
	
	and g1 (f1, a, n_sel);
	and g2 (f2, b, sel);
	or g3 (f, f1, f2);
	not g4 (n_sel, sel);
	assign la = a;
	assign lb = b;
	assign lf = f;

endmodule

// It's a mux 2x1 with auxiliaries leds outputs, discribed in structural level design.