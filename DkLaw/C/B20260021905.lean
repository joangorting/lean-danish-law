import DkLaw.Basic
import DkLaw.D.A20190077729
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20260021905
open DkLaw

def extRefs_A20190077729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077729", "2", 0⟩]
def expectedExtFaults_A20190077729_0 : List ParaFault := []
theorem ext_verified_A20190077729_0 : checkExtParaRefsTo DkLaw.D.A20190077729.law extRefs_A20190077729_0 = expectedExtFaults_A20190077729_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064229", "155", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260068029", "9 a", 0⟩, ⟨"§ 4, stk. 1", "A20260068029", "9 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20260021905
