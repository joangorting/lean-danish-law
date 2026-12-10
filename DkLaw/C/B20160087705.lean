import DkLaw.Basic
import DkLaw.D.A20150158129
import DkLaw.D.A20240043529

namespace DkLaw.C.B20160087705
open DkLaw

def extRefs_A20150158129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20150158129", "3", 0⟩, ⟨"§ 4, stk. 1", "A20150158129", "3", 2⟩, ⟨"§ 4, stk. 2", "A20150158129", "13", 2⟩, ⟨"§ 4, stk. 2", "A20150158129", "13", 3⟩, ⟨"§ 4, stk. 2", "A20150158129", "13", 4⟩, ⟨"§ 5, stk. 1", "A20150158129", "6", 0⟩, ⟨"§ 5, stk. 3", "A20150158129", "3", 3⟩, ⟨"§ 5, stk. 3", "A20150158129", "4", 0⟩, ⟨"§ 6, stk. 3", "A20150158129", "5", 2⟩, ⟨"§ 8, stk. 1", "A20150158129", "4", 0⟩, ⟨"§ 10, stk. 1", "A20150158129", "6", 1⟩, ⟨"§ 11, stk. 1", "A20150158129", "6", 1⟩, ⟨"§ 14", "A20150158129", "3", 2⟩, ⟨"§ 14", "A20150158129", "3", 3⟩, ⟨"§ 15", "A20150158129", "3", 2⟩, ⟨"§ 15", "A20150158129", "9", 2⟩, ⟨"§ 15", "A20150158129", "9", 3⟩, ⟨"§ 15", "A20150158129", "9", 4⟩, ⟨"§ 15", "A20150158129", "9", 5⟩, ⟨"§ 15", "A20150158129", "9", 1⟩]
def expectedExtFaults_A20150158129_0 : List ParaFault := []
theorem ext_verified_A20150158129_0 : checkExtParaRefsTo DkLaw.D.A20150158129.law extRefs_A20150158129_0 = expectedExtFaults_A20150158129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240043529", "57", 0⟩, ⟨"§ 8, stk. 2", "A20240043529", "58", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.B20160087705
