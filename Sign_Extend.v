/**
 * Copyright 2026 Jordan Nzokou
 * Project: Nexvantis
 * 
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

`timescale 1ns/1ps
`default_nettype none

// RISC-V immediate decoder and sign extender.
// ImmSrc encoding: 2'b00=I-type, 2'b01=S-type, 2'b10=B-type.
module Sign_Extend(
    input  wire [31:0] In,
    input  wire [1:0]  ImmSrc,
    output reg  [31:0] Imm_Ext
);

    always @(*) begin
        case (ImmSrc)
            2'b00: Imm_Ext = {{20{In[31]}}, In[31:20]};
            2'b01: Imm_Ext = {{20{In[31]}}, In[31:25], In[11:7]};
            2'b10: Imm_Ext = {{19{In[31]}}, In[31], In[7],
                              In[30:25], In[11:8], 1'b0};
            default: Imm_Ext = 32'b0;
        endcase
    end

endmodule

`default_nettype wire
