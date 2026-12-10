import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20170153230
import DkLaw.D.A20220070030
import DkLaw.D.A20250103129
import DkLaw.D.A20260001329
import DkLaw.D.B20260083005

namespace DkLaw.C.B20260009905
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 14", "A20120010129", "9", 0⟩, ⟨"§ 18, stk. 1", "A20120010129", "3", 0⟩, ⟨"§ 32", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170153230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170153230", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20170153230", "26", 0⟩]
def expectedExtFaults_A20170153230_0 : List ParaFault := []
theorem ext_verified_A20170153230_0 : checkExtParaRefsTo DkLaw.D.A20170153230.law extRefs_A20170153230_0 = expectedExtFaults_A20170153230_0 := by decide +kernel

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20220070030", "12", 0⟩, ⟨"§ 25, stk. 1", "A20220070030", "12", 0⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20250103129", "28", 0⟩, ⟨"§ 32", "A20250103129", "28", 0⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260001329", "42", 0⟩, ⟨"§ 32", "A20260001329", "42", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_B20260083005_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "B20260083005", "44", 0⟩]
def expectedExtFaults_B20260083005_0 : List ParaFault := []
theorem ext_verified_B20260083005_0 : checkExtParaRefsTo DkLaw.D.B20260083005.law extRefs_B20260083005_0 = expectedExtFaults_B20260083005_0 := by decide +kernel

end DkLaw.C.B20260009905
