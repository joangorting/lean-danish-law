import DkLaw.Basic
import DkLaw.D.A20240123029
import DkLaw.D.A20260096429
import DkLaw.D.B20240102705
import DkLaw.D.B20260081005

namespace DkLaw.C.B20010065005
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20240123029", "10", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 3", "A20260096429", "52", 3⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "B20240102705", "12", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

def extRefs_B20260081005_0 : List ExtParaRef := [⟨"§ 5, stk. 8", "B20260081005", "3", 1⟩, ⟨"§ 20, stk. 1", "B20260081005", "49 a", 0⟩, ⟨"§ 20, stk. 1", "B20260081005", "49 b", 0⟩]
def expectedExtFaults_B20260081005_0 : List ParaFault := [⟨"§ 20, stk. 1", "B20260081005 § 49 a", "missing_para"⟩, ⟨"§ 20, stk. 1", "B20260081005 § 49 b", "missing_para"⟩]
theorem ext_verified_B20260081005_0 : checkExtParaRefsTo DkLaw.D.B20260081005.law extRefs_B20260081005_0 = expectedExtFaults_B20260081005_0 := by decide +kernel

end DkLaw.C.B20010065005
