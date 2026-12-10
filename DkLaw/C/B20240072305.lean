import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429
import DkLaw.D.A20260044229

namespace DkLaw.C.B20240072305
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 9, stk. 1", "A20210112229", "6", 0⟩, ⟨"§ 9, stk. 1", "A20210112229", "22", 0⟩, ⟨"§ 25", "A20210112229", "5", 0⟩, ⟨"§ 25", "A20210112229", "7", 0⟩, ⟨"§ 25", "A20210112229", "9", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 19, stk. 3", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044229", "49 f", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 g", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 g", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 h", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 h", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 j", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 k", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 m", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 m", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 n", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 p", 1⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20240072305
