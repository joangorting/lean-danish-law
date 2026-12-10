import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260038329
import DkLaw.D.A20260044029

namespace DkLaw.C.B20080116805
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038129", "19", 4⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "6 a", 3⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 1", "A20260044029", "15", 0⟩, ⟨"§ 1", "A20260044029", "18", 0⟩, ⟨"§ 1", "A20260044029", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20260044029", "21 a", 3⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20080116805
