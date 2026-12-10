import DkLaw.Basic
import DkLaw.D.A20260045329
import DkLaw.D.A20260095329
import DkLaw.D.B20260058905

namespace DkLaw.C.B20220112605
open DkLaw

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 2", "A20260045329", "12", 1⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "42 l", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 4", "B20260058905", "32", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20220112605
