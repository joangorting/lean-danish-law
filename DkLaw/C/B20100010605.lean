import DkLaw.Basic
import DkLaw.D.A20200135029
import DkLaw.D.A20230109329

namespace DkLaw.C.B20100010605
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "90", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "93", 2⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20230109329", "25 a", 0⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.B20100010605
