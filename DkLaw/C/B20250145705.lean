import DkLaw.Basic
import DkLaw.D.A20190079129
import DkLaw.D.A20230039529
import DkLaw.D.A20260037929

namespace DkLaw.C.B20250145705
open DkLaw

def extRefs_A20190079129_0 : List ExtParaRef := [⟨"§ 1", "A20190079129", "4 b", 0⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4 c", 3⟩]
def expectedExtFaults_A20190079129_0 : List ParaFault := []
theorem ext_verified_A20190079129_0 : checkExtParaRefsTo DkLaw.D.A20190079129.law extRefs_A20190079129_0 = expectedExtFaults_A20190079129_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1", "A20230039529", "46 e", 5⟩, ⟨"§ 1", "A20230039529", "46 f", 4⟩, ⟨"Indledning (hjemmel)", "A20230039529", "38", 0⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20260037929_0 : List ExtParaRef := [⟨"§ 1", "A20260037929", "9 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260037929", "9 c", 3⟩]
def expectedExtFaults_A20260037929_0 : List ParaFault := []
theorem ext_verified_A20260037929_0 : checkExtParaRefsTo DkLaw.D.A20260037929.law extRefs_A20260037929_0 = expectedExtFaults_A20260037929_0 := by decide +kernel

end DkLaw.C.B20250145705
