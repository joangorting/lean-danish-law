import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.B20220101605

namespace DkLaw.C.B20090117605
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "378", 0⟩, ⟨"§ 3", "A20250129829", "373", 0⟩, ⟨"§ 3", "A20250129829", "377", 0⟩, ⟨"§ 4", "A20250129829", "379", 0⟩, ⟨"§ 4", "A20250129829", "381", 0⟩, ⟨"§ 5", "A20250129829", "382", 0⟩, ⟨"§ 6, stk. 1", "A20250129829", "370", 0⟩, ⟨"§ 12, stk. 3", "A20250129829", "381", 1⟩, ⟨"§ 18, stk. 1", "A20250129829", "379", 2⟩, ⟨"§ 18, stk. 1", "A20250129829", "19", 0⟩, ⟨"§ 18, stk. 1", "A20250129829", "23", 0⟩, ⟨"§ 24, stk. 1", "A20250129829", "379", 1⟩, ⟨"§ 29, stk. 1", "A20250129829", "379", 1⟩, ⟨"§ 36", "A20250129829", "379", 1⟩, ⟨"§ 37, stk. 2", "A20250129829", "379", 1⟩, ⟨"§ 42", "A20250129829", "380", 0⟩, ⟨"§ 46, stk. 1", "A20250129829", "380", 0⟩, ⟨"§ 46, stk. 4", "A20250129829", "380", 0⟩, ⟨"§ 73, stk. 1", "A20250129829", "440", 0⟩, ⟨"§ 77, stk. 3", "A20250129829", "358", 0⟩, ⟨"§ 84", "A20250129829", "379", 1⟩, ⟨"§ 85", "A20250129829", "380", 0⟩, ⟨"§ 86", "A20250129829", "381", 1⟩, ⟨"§ 87", "A20250129829", "381", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 18, stk. 1", "A20250129829 § 379, stk. 2", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250129829 § 440", "repealed_para"⟩, ⟨"§ 87", "A20250129829 § 381, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_B20220101605_0 : List ExtParaRef := [⟨"§ 17, stk. 5", "B20220101605", "14", 4⟩]
def expectedExtFaults_B20220101605_0 : List ParaFault := [⟨"§ 17, stk. 5", "B20220101605 § 14, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20220101605_0 : checkExtParaRefsTo DkLaw.D.B20220101605.law extRefs_B20220101605_0 = expectedExtFaults_B20220101605_0 := by decide +kernel

end DkLaw.C.B20090117605
