import DkLaw.Basic
import DkLaw.D.A20240126829
import DkLaw.D.A20260089629
import DkLaw.D.B20200082505

namespace DkLaw.C.B20230120105
open DkLaw

def extRefs_A20240126829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240126829", "2", 0⟩]
def expectedExtFaults_A20240126829_0 : List ParaFault := []
theorem ext_verified_A20240126829_0 : checkExtParaRefsTo DkLaw.D.A20240126829.law extRefs_A20240126829_0 = expectedExtFaults_A20240126829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260089629", "2", 0⟩, ⟨"§ 8", "A20260089629", "3", 0⟩, ⟨"§ 9", "A20260089629", "10", 0⟩, ⟨"§ 10", "A20260089629", "2", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20200082505_0 : List ExtParaRef := [⟨"§ 4", "B20200082505", "4", 4⟩, ⟨"§ 8", "B20200082505", "15", 3⟩]
def expectedExtFaults_B20200082505_0 : List ParaFault := []
theorem ext_verified_B20200082505_0 : checkExtParaRefsTo DkLaw.D.B20200082505.law extRefs_B20200082505_0 = expectedExtFaults_B20200082505_0 := by decide +kernel

end DkLaw.C.B20230120105
