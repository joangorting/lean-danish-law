import DkLaw.Basic
import DkLaw.D.A20180002929
import DkLaw.D.A20200135329
import DkLaw.D.A20230128429
import DkLaw.D.A20240020929
import DkLaw.D.A20250122829

namespace DkLaw.C.B20110122905
open DkLaw

def extRefs_A20180002929_0 : List ExtParaRef := [⟨"§ 28, stk. 3", "A20180002929", "2", 1⟩]
def expectedExtFaults_A20180002929_0 : List ParaFault := []
theorem ext_verified_A20180002929_0 : checkExtParaRefsTo DkLaw.D.A20180002929.law extRefs_A20180002929_0 = expectedExtFaults_A20180002929_0 := by decide +kernel

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20200135329", "9", 2⟩, ⟨"§ 14, stk. 2", "A20200135329", "9", 4⟩, ⟨"§ 27, stk. 2", "A20200135329", "9", 2⟩, ⟨"§ 27, stk. 2", "A20200135329", "9", 4⟩, ⟨"§ 27, stk. 3", "A20200135329", "9", 1⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20230128429", "11", 0⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "A20240020929", "28", 3⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 37, stk. 3", "A20250122829", "42", 1⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := [⟨"§ 37, stk. 3", "A20250122829 § 42", "repealed_para"⟩]
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20110122905
