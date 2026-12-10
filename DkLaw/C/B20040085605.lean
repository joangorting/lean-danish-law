import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.A20260087029

namespace DkLaw.C.B20040085605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4", "A20260011829", "19", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "26", 1⟩, ⟨"§ 1", "A20260087029", "26", 2⟩, ⟨"§ 1", "A20260087029", "26", 3⟩, ⟨"§ 1", "A20260087029", "26", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20040085605
