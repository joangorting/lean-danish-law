import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20200011429
import DkLaw.D.A20200011529
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929

namespace DkLaw.C.B20230150505
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20190121729", "69", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011529", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1 a", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "4", 5⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240092729", "65", 2⟩, ⟨"§ 9, stk. 2", "A20240092729", "3", 1⟩, ⟨"§ 9, stk. 2", "A20240092729", "3", 2⟩, ⟨"§ 9, stk. 2", "A20240092729", "3", 3⟩, ⟨"§ 9, stk. 2", "A20240092729", "18", 1⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240114929", "18", 1⟩, ⟨"§ 4, stk. 2", "A20240114929", "22", 3⟩, ⟨"§ 4, stk. 3", "A20240114929", "58", 2⟩, ⟨"§ 4, stk. 4", "A20240114929", "58", 3⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20230150505
