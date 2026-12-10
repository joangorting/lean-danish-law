import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20250020629
import DkLaw.D.A20260097529

namespace DkLaw.C.B20190022005
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 16", "A20120010129", "4", 0⟩, ⟨"§ 16", "A20120010129", "6", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20250020629", "24", 4⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 1", "A20260097529", "1 a", 0⟩, ⟨"§ 1", "A20260097529", "1 b", 0⟩, ⟨"§ 9", "A20260097529", "15", 0⟩, ⟨"§ 17, stk. 1", "A20260097529", "19", 2⟩, ⟨"§ 17, stk. 1", "A20260097529", "19", 4⟩, ⟨"§ 17, stk. 1", "A20260097529", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260097529", "21 a", 1⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20190022005
