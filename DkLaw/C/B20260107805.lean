import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20210112229
import DkLaw.D.A20250033329

namespace DkLaw.C.B20260107805
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20140043329", "8", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20210112229", "5", 3⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250033329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250033329", "5", 1⟩, ⟨"§ 1, stk. 2", "A20250033329", "10", 0⟩, ⟨"§ 3, stk. 5", "A20250033329", "9", 4⟩, ⟨"§ 6, stk. 1", "A20250033329", "8", 2⟩, ⟨"§ 8, stk. 1", "A20250033329", "8", 3⟩, ⟨"§ 8, stk. 2", "A20250033329", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20250033329", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20250033329", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20250033329", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20250033329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20250033329", "18", 2⟩]
def expectedExtFaults_A20250033329_0 : List ParaFault := []
theorem ext_verified_A20250033329_0 : checkExtParaRefsTo DkLaw.D.A20250033329.law extRefs_A20250033329_0 = expectedExtFaults_A20250033329_0 := by decide +kernel

end DkLaw.C.B20260107805
