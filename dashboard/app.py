import streamlit as st


st.set_page_config(
    page_title="Low Power ALU Dashboard",
    layout="wide"
)


st.title("⚡ Low Power ALU Design using Verilog")

st.write(
"""
Interactive dashboard for ALU operation visualization.
"""
)


st.sidebar.header("ALU Inputs")


A = st.sidebar.number_input(
    "Operand A",
    min_value=0,
    max_value=255,
    value=10
)


B = st.sidebar.number_input(
    "Operand B",
    min_value=0,
    max_value=255,
    value=5
)


opcode = st.sidebar.selectbox(
    "Select Operation",

[
"0000 ADD",
"0001 SUB",
"0010 AND",
"0011 OR",
"0100 XOR",
"0101 NOT A",
"0110 SHIFT LEFT",
"0111 SHIFT RIGHT",
"1000 INC A",
"1001 DEC A",
"1010 COMPARE"

]

)


lp_mode = st.sidebar.checkbox(
    "Low Power Mode"
)


enable = st.sidebar.checkbox(
    "Enable ALU",
    value=True
)



result = 0



if enable:


    if opcode.startswith("0000"):
        result=A+B

    elif opcode.startswith("0001"):
        result=A-B

    elif opcode.startswith("0010"):
        result=A&B

    elif opcode.startswith("0011"):
        result=A|B

    elif opcode.startswith("0100"):
        result=A^B

    elif opcode.startswith("0101"):
        result=~A & 255

    elif opcode.startswith("0110"):
        result=(A<<1)&255

    elif opcode.startswith("0111"):
        result=A>>1

    elif opcode.startswith("1000"):
        result=A+1

    elif opcode.startswith("1001"):
        result=A-1

    elif opcode.startswith("1010"):
        result=1 if A>B else 0


else:

    result=0



st.subheader("ALU Output")


col1,col2,col3,col4=st.columns(4)


col1.metric(
"Result",
result
)


col2.metric(
"Binary",
bin(result & 255)
)


col3.metric(
"Zero Flag",
"1" if result==0 else "0"
)


col4.metric(
"Negative Flag",
"1" if result<0 else "0"
)



st.subheader("Low Power Status")


if lp_mode:

    st.success(
    "Low Power Mode Enabled : Operand isolation active"
    )

else:

    st.warning(
    "Normal Power Mode"
    )



st.subheader("Architecture Flow")


st.code(

"""
Input A,B
     |
 Opcode Decoder
     |
Arithmetic / Logic Unit
     |
Low Power Control
     |
Result + Flags

"""

)