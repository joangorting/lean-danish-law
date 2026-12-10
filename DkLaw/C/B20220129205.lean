import DkLaw.Basic
import DkLaw.D.A20260020629
import DkLaw.D.A20260044229
import DkLaw.D.A20260064129

namespace DkLaw.C.B20220129205
open DkLaw

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260020629", "27", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 7", "A20260044229", "2", 3⟩, ⟨"§ 7", "A20260044229", "2", 2⟩, ⟨"§ 7", "A20260044229", "2", 1⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260064129", "83", 0⟩, ⟨"§ 3, stk. 4", "A20260064129", "97", 0⟩, ⟨"§ 3, stk. 4", "A20260064129", "84", 0⟩, ⟨"§ 9", "A20260064129", "95", 6⟩, ⟨"§ 9", "A20260064129", "96", 4⟩, ⟨"§ 11, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 11, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 12, stk. 1", "A20260064129", "95", 3⟩, ⟨"§ 12, stk. 1", "A20260064129", "95", 4⟩, ⟨"§ 14, stk. 3", "A20260064129", "95", 3⟩, ⟨"§ 14, stk. 3", "A20260064129", "95", 4⟩, ⟨"§ 14, stk. 4", "A20260064129", "95", 6⟩, ⟨"§ 14, stk. 4", "A20260064129", "96", 4⟩, ⟨"§ 16", "A20260064129", "95", 0⟩, ⟨"§ 16", "A20260064129", "96", 0⟩, ⟨"§ 16", "A20260064129", "96 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "96 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260064129", "96 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260064129", "96 c", 3⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20220129205
