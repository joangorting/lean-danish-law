import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.B20170013105
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20160171530", "3", 0⟩, ⟨"§ 2, stk. 1", "A20160171530", "2", 1⟩, ⟨"§ 2, stk. 1", "A20160171530", "6", 1⟩, ⟨"§ 2, stk. 2", "A20160171530", "6", 1⟩, ⟨"§ 2, stk. 4", "A20160171530", "6", 2⟩, ⟨"§ 2, stk. 5", "A20160171530", "3", 1⟩, ⟨"§ 3, stk. 1", "A20160171530", "2", 1⟩, ⟨"§ 3, stk. 1", "A20160171530", "7", 1⟩, ⟨"§ 3, stk. 2", "A20160171530", "2", 1⟩, ⟨"§ 3, stk. 2", "A20160171530", "5", 0⟩, ⟨"§ 3, stk. 4", "A20160171530", "6", 2⟩, ⟨"§ 4, stk. 1", "A20160171530", "14", 0⟩, ⟨"§ 5, stk. 1", "A20160171530", "2", 3⟩, ⟨"§ 7, stk. 1", "A20160171530", "1", 1⟩, ⟨"§ 9, stk. 1", "A20160171530", "1", 0⟩, ⟨"§ 13, stk. 1", "A20160171530", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20160171530", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20160171530", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20160171530", "22", 0⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.B20170013105
