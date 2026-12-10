import DkLaw.Basic
import DkLaw.D.A20250174129
import DkLaw.D.B20220112805

namespace DkLaw.C.B20210044105
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250174129", "48", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_B20220112805_0 : List ExtParaRef := [⟨"§ 9", "B20220112805", "1", 0⟩, ⟨"§ 9", "B20220112805", "15", 0⟩, ⟨"§ 9", "B20220112805", "16", 1⟩, ⟨"§ 9", "B20220112805", "16", 2⟩, ⟨"§ 9", "B20220112805", "16", 3⟩, ⟨"§ 9", "B20220112805", "16", 4⟩, ⟨"§ 9", "B20220112805", "17", 0⟩, ⟨"§ 9", "B20220112805", "19", 0⟩]
def expectedExtFaults_B20220112805_0 : List ParaFault := []
theorem ext_verified_B20220112805_0 : checkExtParaRefsTo DkLaw.D.B20220112805.law extRefs_B20220112805_0 = expectedExtFaults_B20220112805_0 := by decide +kernel

end DkLaw.C.B20210044105
