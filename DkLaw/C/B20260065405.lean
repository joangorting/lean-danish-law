import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260075930
import DkLaw.D.B20220116305

namespace DkLaw.C.B20260065405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 81", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260075930_0 : List ExtParaRef := [⟨"§ 2", "A20260075930", "29", 0⟩, ⟨"§ 2", "A20260075930", "5", 1⟩, ⟨"§ 2", "A20260075930", "22", 1⟩, ⟨"§ 2", "A20260075930", "22", 2⟩, ⟨"§ 3, stk. 3", "A20260075930", "6", 0⟩, ⟨"§ 3, stk. 6", "A20260075930", "9", 1⟩, ⟨"§ 13, stk. 1", "A20260075930", "16", 1⟩, ⟨"§ 14, stk. 1", "A20260075930", "16", 1⟩, ⟨"§ 14, stk. 5", "A20260075930", "41", 0⟩, ⟨"§ 47, stk. 1", "A20260075930", "22", 1⟩, ⟨"§ 47, stk. 1", "A20260075930", "30", 0⟩, ⟨"§ 47, stk. 1", "A20260075930", "33", 0⟩, ⟨"§ 47, stk. 1", "A20260075930", "46", 0⟩, ⟨"§ 65, stk. 1", "A20260075930", "32", 2⟩, ⟨"§ 65, stk. 3", "A20260075930", "33", 3⟩, ⟨"§ 66, stk. 1", "A20260075930", "42", 0⟩, ⟨"§ 66, stk. 2", "A20260075930", "34", 1⟩, ⟨"§ 66, stk. 3", "A20260075930", "29", 0⟩, ⟨"§ 67", "A20260075930", "43", 4⟩, ⟨"§ 83, stk. 1", "A20260075930", "12", 0⟩, ⟨"§ 83, stk. 1", "A20260075930", "53", 1⟩, ⟨"§ 83, stk. 2", "A20260075930", "54", 2⟩, ⟨"§ 83, stk. 3", "A20260075930", "54", 3⟩]
def expectedExtFaults_A20260075930_0 : List ParaFault := []
theorem ext_verified_A20260075930_0 : checkExtParaRefsTo DkLaw.D.A20260075930.law extRefs_A20260075930_0 = expectedExtFaults_A20260075930_0 := by decide +kernel

def extRefs_B20220116305_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "B20220116305", "2", 0⟩]
def expectedExtFaults_B20220116305_0 : List ParaFault := []
theorem ext_verified_B20220116305_0 : checkExtParaRefsTo DkLaw.D.B20220116305.law extRefs_B20220116305_0 = expectedExtFaults_B20220116305_0 := by decide +kernel

end DkLaw.C.B20260065405
