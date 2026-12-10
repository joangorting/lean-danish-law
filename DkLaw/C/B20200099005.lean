import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20260066329

namespace DkLaw.C.B20200099005
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260066329", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20260066329", "58 a", 4⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.B20200099005
