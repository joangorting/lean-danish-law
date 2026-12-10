import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20200011429

namespace DkLaw.C.B20230035505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 23, stk. 5", "A20140043329", "19", 0⟩, ⟨"§ 23, stk. 6", "A20140043329", "19", 0⟩, ⟨"§ 23, stk. 7", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"§ 18", "A20200011429", "8", 0⟩, ⟨"§ 18", "A20200011429", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20200011429", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

end DkLaw.C.B20230035505
