import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20190127029

namespace DkLaw.C.B20170107905
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20170041030", "16", 4⟩, ⟨"§ 13, stk. 2", "A20170041030", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170041030", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170041030", "16", 4⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20190127029", "2", 0⟩, ⟨"§ 1, stk. 3", "A20190127029", "2 a", 1⟩, ⟨"§ 13, stk. 2", "A20190127029", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20190127029", "2 a", 3⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20170107905
