import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240046029
import DkLaw.D.B20260083005

namespace DkLaw.C.B20200116905
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 2", "A20210128429", "4", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2", "A20240046029", "25 a", 3⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_B20260083005_0 : List ExtParaRef := [⟨"§ 2", "B20260083005", "2", 1⟩]
def expectedExtFaults_B20260083005_0 : List ParaFault := []
theorem ext_verified_B20260083005_0 : checkExtParaRefsTo DkLaw.D.B20260083005.law extRefs_B20260083005_0 = expectedExtFaults_B20260083005_0 := by decide +kernel

end DkLaw.C.B20200116905
