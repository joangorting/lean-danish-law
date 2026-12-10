import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20250053729

namespace DkLaw.C.B20190062405
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230054229", "1", 1⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250053729", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20250053729", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20250053729", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20250053729", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20250053729", "23", 0⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

end DkLaw.C.B20190062405
