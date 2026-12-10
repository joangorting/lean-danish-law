import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20220070030
import DkLaw.D.B20260083005

namespace DkLaw.C.B20250019505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20120010129", "3", 0⟩, ⟨"§ 8, stk. 1", "A20120010129", "9", 0⟩, ⟨"§ 8, stk. 1", "A20120010129", "12", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20220070030", "12", 0⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

def extRefs_B20260083005_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20260083005", "44", 0⟩]
def expectedExtFaults_B20260083005_0 : List ParaFault := []
theorem ext_verified_B20260083005_0 : checkExtParaRefsTo DkLaw.D.B20260083005.law extRefs_B20260083005_0 = expectedExtFaults_B20260083005_0 := by decide +kernel

end DkLaw.C.B20250019505
