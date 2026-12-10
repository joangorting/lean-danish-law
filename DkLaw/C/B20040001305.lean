import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.B20040001305
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 2", "A20170051029", "2", 1⟩, ⟨"§ 2", "A20170051029", "7", 2⟩, ⟨"§ 2", "A20170051029", "24", 1⟩, ⟨"§ 3", "A20170051029", "7", 2⟩, ⟨"§ 4", "A20170051029", "31", 2⟩, ⟨"§ 4", "A20170051029", "24", 3⟩, ⟨"§ 5", "A20170051029", "7", 1⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.B20040001305
