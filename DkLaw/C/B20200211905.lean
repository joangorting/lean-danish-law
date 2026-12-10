import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20200211905
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20210079429", "19", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "34", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "37", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "37", 3⟩, ⟨"§ 7, stk. 1", "A20210079429", "38", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "38 b", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "38 c", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "38 e", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "48", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "73", 0⟩, ⟨"§ 7, stk. 1", "A20210079429", "82", 2⟩, ⟨"§ 7, stk. 1", "A20210079429", "96", 3⟩, ⟨"§ 7, stk. 1", "A20210079429", "96", 4⟩, ⟨"§ 7, stk. 1", "A20210079429", "96", 5⟩, ⟨"§ 7, stk. 2", "A20210079429", "109", 1⟩, ⟨"§ 8", "A20210079429", "94", 3⟩, ⟨"Indledning (hjemmel)", "A20210079429", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "109", 1⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20200211905
