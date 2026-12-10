import DkLaw.Basic
import DkLaw.D.A20020071229
import DkLaw.D.A20240015229
import DkLaw.D.A20240090729

namespace DkLaw.C.B20200117705
open DkLaw

def extRefs_A20020071229_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20020071229", "9", 3⟩, ⟨"§ 2, stk. 3", "A20020071229", "9", 4⟩, ⟨"§ 2, stk. 3", "A20020071229", "9", 5⟩, ⟨"§ 3, stk. 3", "A20020071229", "9", 3⟩, ⟨"§ 3, stk. 3", "A20020071229", "9", 4⟩, ⟨"§ 3, stk. 3", "A20020071229", "9", 5⟩, ⟨"§ 11, stk. 2", "A20020071229", "9", 3⟩, ⟨"§ 11, stk. 2", "A20020071229", "9", 4⟩, ⟨"§ 11, stk. 2", "A20020071229", "9", 5⟩]
def expectedExtFaults_A20020071229_0 : List ParaFault := []
theorem ext_verified_A20020071229_0 : checkExtParaRefsTo DkLaw.D.A20020071229.law extRefs_A20020071229_0 = expectedExtFaults_A20020071229_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240015229", "48 a", 4⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240015229 § 48 a", "missing_para"⟩]
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 1", "A20240090729", "28", 0⟩, ⟨"§ 2, stk. 1", "A20240090729", "28", 0⟩, ⟨"§ 6, stk. 2", "A20240090729", "20", 2⟩, ⟨"§ 7, stk. 1", "A20240090729", "24", 0⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

end DkLaw.C.B20200117705
