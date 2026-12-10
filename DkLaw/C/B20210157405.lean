import DkLaw.Basic
import DkLaw.D.A20210028530

namespace DkLaw.C.B20210157405
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210028530", "38", 1⟩, ⟨"§ 3, stk. 1", "A20210028530", "38", 2⟩, ⟨"§ 4", "A20210028530", "38", 1⟩, ⟨"§ 4", "A20210028530", "38", 2⟩, ⟨"§ 6", "A20210028530", "38", 1⟩, ⟨"§ 6", "A20210028530", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20210028530", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20210028530", "38", 3⟩, ⟨"Indledning (hjemmel)", "A20210028530", "38", 4⟩, ⟨"Indledning (hjemmel)", "A20210028530", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20210028530", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20210028530", "42", 1⟩, ⟨"Indledning (hjemmel)", "A20210028530", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20210028530", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20210028530", "9", 1⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := []
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

end DkLaw.C.B20210157405
