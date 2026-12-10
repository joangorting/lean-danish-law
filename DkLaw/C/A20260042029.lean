import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260038329
import DkLaw.D.A20260065829
import DkLaw.D.A20260070529

namespace DkLaw.C.A20260042029
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 46 a", "A20260036629", "47 b", 0⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 46 a", "A20260038329", "8 b", 0⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260065829", "26", 6⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260070529_0 : List ExtParaRef := [⟨"§ 18, stk. 5", "A20260070529", "33", 0⟩]
def expectedExtFaults_A20260070529_0 : List ParaFault := []
theorem ext_verified_A20260070529_0 : checkExtParaRefsTo DkLaw.D.A20260070529.law extRefs_A20260070529_0 = expectedExtFaults_A20260070529_0 := by decide +kernel

end DkLaw.C.A20260042029
