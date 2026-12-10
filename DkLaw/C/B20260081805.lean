import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20140043329
import DkLaw.D.B20260058905

namespace DkLaw.C.B20260081805
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20120010129", "9", 0⟩, ⟨"§ 22, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "32 a", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "B20260058905", "32", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20260081805
