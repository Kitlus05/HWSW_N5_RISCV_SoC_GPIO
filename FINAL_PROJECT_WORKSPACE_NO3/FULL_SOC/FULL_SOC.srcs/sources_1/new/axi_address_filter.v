module axi_address_filter (
    // K?t n?i v?i SmartConnect (S)
    input  [31:0] s_axi_awaddr, input s_axi_awvalid, output s_axi_awready,
    input  [31:0] s_axi_wdata,  input s_axi_wvalid,  output s_axi_wready,
    output [1:0]  s_axi_bresp,  output s_axi_bvalid,  input  s_axi_bready,
    input  [31:0] s_axi_araddr, input s_axi_arvalid, output s_axi_arready,
    output [31:0] s_axi_rdata,  output [1:0] s_axi_rresp, output s_axi_rvalid, input s_axi_rready,

    // K?t n?i v?i AXI GPIO (M)
    output [31:0] m_axi_awaddr, output m_axi_awvalid, input m_axi_awready,
    output [31:0] m_axi_wdata,  output m_axi_wvalid,  input m_axi_wready,
    input  [1:0]  m_axi_bresp,  input  m_axi_bvalid,  output m_axi_bready,
    output [31:0] m_axi_araddr, output m_axi_arvalid, input m_axi_arready,
    input  [31:0] m_axi_rdata,  input  [1:0] m_axi_rresp, input m_axi_rvalid, output m_axi_rready
);

    // Logic gi?i mã: Ki?m tra ??a ch?
    wire aw_match = (s_axi_awaddr[31:12] == 20'h40000);
    wire ar_match = (s_axi_araddr[31:12] == 20'h40000);

    // --- Kênh Ghi ---
    assign m_axi_awaddr  = s_axi_awaddr;
    assign m_axi_awvalid = s_axi_awvalid & aw_match;
    assign s_axi_awready = m_axi_awready & aw_match;

    assign m_axi_wdata   = s_axi_wdata;
    assign m_axi_wvalid  = s_axi_wvalid & aw_match;
    assign s_axi_wready  = m_axi_wready & aw_match;

    // Kênh B: Truy?n th?ng (Vì n?u l?nh ?ã qua ???c AW/W thì B ph?i v? ???c)
    assign s_axi_bresp   = m_axi_bresp;
    assign s_axi_bvalid  = m_axi_bvalid;
    assign m_axi_bready  = s_axi_bready;

    // --- Kênh ??c ---
    assign m_axi_araddr  = s_axi_araddr;
    assign m_axi_arvalid = s_axi_arvalid & ar_match;
    assign s_axi_arready = m_axi_arready & ar_match;

    assign s_axi_rdata   = m_axi_rdata;
    assign s_axi_rresp   = m_axi_rresp;
    assign s_axi_rvalid  = m_axi_rvalid & ar_match;
    assign m_axi_rready  = s_axi_rready;

endmodule