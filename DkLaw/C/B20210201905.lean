import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20210068629
import DkLaw.D.A20240028929

namespace DkLaw.C.B20210201905
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20170041030", "22", 0⟩, ⟨"§ 1, stk. 2", "A20170041030", "22", 2⟩, ⟨"§ 6, stk. 1", "A20170041030", "27", 0⟩, ⟨"§ 6, stk. 5", "A20170041030", "20", 2⟩, ⟨"§ 6, stk. 5", "A20170041030", "20", 1⟩, ⟨"§ 8, stk. 2", "A20170041030", "22", 0⟩, ⟨"§ 10, stk. 2", "A20170041030", "15", 0⟩, ⟨"§ 10, stk. 2", "A20170041030", "17", 1⟩, ⟨"§ 10, stk. 2", "A20170041030", "17", 2⟩, ⟨"§ 10, stk. 2", "A20170041030", "17", 3⟩, ⟨"§ 10, stk. 3", "A20170041030", "25", 0⟩, ⟨"§ 10, stk. 3", "A20170041030", "29", 0⟩, ⟨"§ 10, stk. 3", "A20170041030", "27", 1⟩, ⟨"§ 11, stk. 2", "A20170041030", "28", 0⟩, ⟨"§ 11, stk. 2", "A20170041030", "29", 0⟩, ⟨"§ 11, stk. 3", "A20170041030", "28", 1⟩, ⟨"§ 11, stk. 3", "A20170041030", "28", 2⟩, ⟨"§ 11, stk. 4", "A20170041030", "28", 3⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210068629", "7", 1⟩, ⟨"§ 2, stk. 2", "A20210068629", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20210068629", "2 a", 5⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20240028929", "3", 9⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

end DkLaw.C.B20210201905
