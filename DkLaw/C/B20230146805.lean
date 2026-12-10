import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260097029

namespace DkLaw.C.B20230146805
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "97", 0⟩, ⟨"§ 2, stk. 2", "A20260064129", "97", 0⟩, ⟨"§ 5, stk. 2", "A20260064129", "97", 0⟩, ⟨"§ 9, stk. 3", "A20260064129", "100", 0⟩, ⟨"§ 11, stk. 1", "A20260064129", "95", 2⟩, ⟨"Indledning (hjemmel)", "A20260064129", "97", 9⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064229", "89", 0⟩, ⟨"§ 3, stk. 2", "A20260064229", "32", 1⟩, ⟨"§ 3, stk. 2", "A20260064229", "46", 0⟩, ⟨"§ 3, stk. 2", "A20260064229", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "89", 6⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 1, stk. 2", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20230146805
