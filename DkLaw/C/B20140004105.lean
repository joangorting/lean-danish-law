import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260038329
import DkLaw.D.A20260044029

namespace DkLaw.C.B20140004105
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "69", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 11⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "18", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20260044029", "38", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20140004105
