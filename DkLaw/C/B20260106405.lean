import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230027129
import DkLaw.D.A20260054429
import DkLaw.D.B20260089205

namespace DkLaw.C.B20260106405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20140045929", "3", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 3", "A20230027129", "4", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260054429", "5", 0⟩, ⟨"§ 1, stk. 2", "A20260054429", "72 a", 1⟩, ⟨"§ 1, stk. 2", "A20260054429", "72 a", 5⟩, ⟨"§ 3", "A20260054429", "46", 0⟩, ⟨"§ 3", "A20260054429", "19 d", 0⟩, ⟨"§ 3", "A20260054429", "19 a", 0⟩, ⟨"§ 3", "A20260054429", "77", 0⟩, ⟨"§ 3", "A20260054429", "82", 4⟩, ⟨"§ 3", "A20260054429", "84 b", 3⟩, ⟨"§ 3", "A20260054429", "78", 1⟩, ⟨"§ 4", "A20260054429", "46", 0⟩, ⟨"§ 4", "A20260054429", "20 a", 0⟩, ⟨"§ 4", "A20260054429", "77", 0⟩, ⟨"§ 4", "A20260054429", "82", 4⟩, ⟨"§ 4", "A20260054429", "82", 1⟩, ⟨"§ 5", "A20260054429", "72 a", 1⟩, ⟨"§ 5", "A20260054429", "72 a", 5⟩, ⟨"§ 5", "A20260054429", "6 b", 1⟩, ⟨"§ 5", "A20260054429", "20 c", 2⟩, ⟨"§ 5", "A20260054429", "82 c", 0⟩, ⟨"§ 5", "A20260054429", "82 b", 0⟩, ⟨"§ 5", "A20260054429", "72 f", 2⟩, ⟨"§ 5", "A20260054429", "82 a", 0⟩, ⟨"§ 6", "A20260054429", "72 a", 1⟩, ⟨"§ 8", "A20260054429", "73 a", 0⟩, ⟨"§ 8", "A20260054429", "76", 1⟩, ⟨"§ 8", "A20260054429", "76", 2⟩, ⟨"§ 9", "A20260054429", "69", 0⟩, ⟨"§ 9", "A20260054429", "73 a", 0⟩, ⟨"§ 9", "A20260054429", "76", 1⟩, ⟨"§ 9", "A20260054429", "76", 2⟩, ⟨"§ 10", "A20260054429", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 3⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20260089205_0 : List ExtParaRef := [⟨"§ 3", "B20260089205", "18", 0⟩, ⟨"§ 3", "B20260089205", "19", 0⟩, ⟨"§ 4", "B20260089205", "18", 0⟩, ⟨"§ 4", "B20260089205", "19", 0⟩]
def expectedExtFaults_B20260089205_0 : List ParaFault := []
theorem ext_verified_B20260089205_0 : checkExtParaRefsTo DkLaw.D.B20260089205.law extRefs_B20260089205_0 = expectedExtFaults_B20260089205_0 := by decide +kernel

end DkLaw.C.B20260106405
