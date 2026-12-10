import DkLaw.Basic
import DkLaw.D.A20210079429
import DkLaw.D.B20110077005

namespace DkLaw.C.B20200211205
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210079429", "8", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "21", 0⟩, ⟨"§ 4, stk. 8", "A20210079429", "15", 3⟩, ⟨"§ 5", "A20210079429", "38", 0⟩, ⟨"§ 7", "A20210079429", "38 c", 0⟩, ⟨"§ 12, stk. 1", "A20210079429", "49", 1⟩, ⟨"§ 12, stk. 3", "A20210079429", "87", 1⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_B20110077005_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20110077005", "3", 0⟩, ⟨"§ 8, stk. 2", "B20110077005", "4", 0⟩, ⟨"§ 8, stk. 2", "B20110077005", "6", 0⟩]
def expectedExtFaults_B20110077005_0 : List ParaFault := []
theorem ext_verified_B20110077005_0 : checkExtParaRefsTo DkLaw.D.B20110077005.law extRefs_B20110077005_0 = expectedExtFaults_B20110077005_0 := by decide +kernel

end DkLaw.C.B20200211205
