import DkLaw.Basic
import DkLaw.D.A20230081229
import DkLaw.D.A20230104029
import DkLaw.D.A20240005329

namespace DkLaw.C.B20250154905
open DkLaw

def extRefs_A20230081229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230081229", "28", 3⟩]
def expectedExtFaults_A20230081229_0 : List ParaFault := []
theorem ext_verified_A20230081229_0 : checkExtParaRefsTo DkLaw.D.A20230081229.law extRefs_A20230081229_0 = expectedExtFaults_A20230081229_0 := by decide +kernel

def extRefs_A20230104029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230104029", "34", 8⟩, ⟨"§ 2, stk. 2", "A20230104029", "44", 1⟩, ⟨"§ 2, stk. 4", "A20230104029", "38", 4⟩, ⟨"§ 5, stk. 2", "A20230104029", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20230104029", "48", 0⟩]
def expectedExtFaults_A20230104029_0 : List ParaFault := []
theorem ext_verified_A20230104029_0 : checkExtParaRefsTo DkLaw.D.A20230104029.law extRefs_A20230104029_0 = expectedExtFaults_A20230104029_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 3", "A20240005329", "39", 1⟩, ⟨"§ 3", "A20240005329", "39", 2⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B20250154905
