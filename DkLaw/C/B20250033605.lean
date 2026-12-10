import DkLaw.Basic
import DkLaw.D.A20180061029
import DkLaw.D.A20200128129

namespace DkLaw.C.B20250033605
open DkLaw

def extRefs_A20180061029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180061029", "3 a", 0⟩]
def expectedExtFaults_A20180061029_0 : List ParaFault := []
theorem ext_verified_A20180061029_0 : checkExtParaRefsTo DkLaw.D.A20180061029.law extRefs_A20180061029_0 = expectedExtFaults_A20180061029_0 := by decide +kernel

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 11", "A20200128129", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200128129", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200128129", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20200128129", "6 c", 4⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

end DkLaw.C.B20250033605
