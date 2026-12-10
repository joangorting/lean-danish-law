import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260075930
import DkLaw.D.B20220116305

namespace DkLaw.C.B20230106005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 68", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260075930_0 : List ExtParaRef := [⟨"§ 2", "A20260075930", "29", 0⟩, ⟨"§ 2", "A20260075930", "5", 1⟩, ⟨"§ 2", "A20260075930", "22", 1⟩, ⟨"§ 2", "A20260075930", "22", 2⟩, ⟨"§ 3, stk. 2", "A20260075930", "7", 2⟩, ⟨"§ 3, stk. 3", "A20260075930", "6", 0⟩, ⟨"§ 3, stk. 6", "A20260075930", "9", 1⟩, ⟨"§ 5, stk. 1", "A20260075930", "17", 1⟩, ⟨"§ 5, stk. 1", "A20260075930", "17", 2⟩, ⟨"§ 5, stk. 1", "A20260075930", "17", 3⟩, ⟨"§ 5, stk. 1", "A20260075930", "17", 4⟩, ⟨"§ 9, stk. 1", "A20260075930", "16", 1⟩, ⟨"§ 10, stk. 1", "A20260075930", "16", 1⟩, ⟨"§ 10, stk. 5", "A20260075930", "41", 0⟩, ⟨"§ 39, stk. 1", "A20260075930", "22", 1⟩, ⟨"§ 39, stk. 1", "A20260075930", "22", 2⟩, ⟨"§ 54, stk. 1", "A20260075930", "32", 2⟩, ⟨"§ 54, stk. 3", "A20260075930", "33", 3⟩, ⟨"§ 55, stk. 1", "A20260075930", "42", 0⟩, ⟨"§ 55, stk. 2", "A20260075930", "34", 1⟩, ⟨"§ 55, stk. 3", "A20260075930", "29", 0⟩, ⟨"§ 56", "A20260075930", "43", 4⟩, ⟨"§ 59, stk. 1", "A20260075930", "3", 1⟩, ⟨"§ 70, stk. 1", "A20260075930", "12", 0⟩, ⟨"§ 70, stk. 1", "A20260075930", "53", 1⟩, ⟨"§ 70, stk. 2", "A20260075930", "54", 2⟩, ⟨"§ 70, stk. 3", "A20260075930", "54", 3⟩]
def expectedExtFaults_A20260075930_0 : List ParaFault := [⟨"§ 3, stk. 2", "A20260075930 § 7, stk. 2", "stk_out_of_range"⟩, ⟨"§ 5, stk. 1", "A20260075930 § 17, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260075930_0 : checkExtParaRefsTo DkLaw.D.A20260075930.law extRefs_A20260075930_0 = expectedExtFaults_A20260075930_0 := by decide +kernel

def extRefs_B20220116305_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "B20220116305", "2", 0⟩]
def expectedExtFaults_B20220116305_0 : List ParaFault := []
theorem ext_verified_B20220116305_0 : checkExtParaRefsTo DkLaw.D.B20220116305.law extRefs_B20220116305_0 = expectedExtFaults_B20220116305_0 := by decide +kernel

end DkLaw.C.B20230106005
