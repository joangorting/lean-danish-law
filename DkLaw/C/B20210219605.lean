import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20210219605
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250033129", "251", 1⟩, ⟨"§ 2, stk. 1", "A20250033129", "251", 2⟩, ⟨"§ 2, stk. 2", "A20250033129", "247", 4⟩, ⟨"§ 2, stk. 3", "A20250033129", "252", 0⟩, ⟨"§ 3, stk. 1", "A20250033129", "236", 0⟩, ⟨"§ 3, stk. 1", "A20250033129", "249", 1⟩, ⟨"§ 3, stk. 1", "A20250033129", "250", 1⟩, ⟨"§ 3, stk. 1", "A20250033129", "237", 3⟩, ⟨"§ 3, stk. 1", "A20250033129", "239", 3⟩, ⟨"§ 3, stk. 1", "A20250033129", "243", 1⟩, ⟨"§ 3, stk. 1", "A20250033129", "244", 5⟩, ⟨"§ 3, stk. 1", "A20250033129", "245", 1⟩, ⟨"§ 3, stk. 1", "A20250033129", "247", 2⟩, ⟨"§ 3, stk. 1", "A20250033129", "251", 2⟩, ⟨"§ 3, stk. 1", "A20250033129", "244", 1⟩, ⟨"§ 3, stk. 1", "A20250033129", "244", 3⟩, ⟨"§ 3, stk. 1", "A20250033129", "245", 7⟩, ⟨"§ 3, stk. 1", "A20250033129", "245", 8⟩, ⟨"§ 3, stk. 1", "A20250033129", "246", 1⟩, ⟨"§ 3, stk. 2", "A20250033129", "237", 0⟩, ⟨"§ 10, stk. 1", "A20250033129", "250", 1⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 7", "A20260043229", "209", 0⟩, ⟨"§ 7", "A20260043229", "213", 0⟩, ⟨"§ 10, stk. 1", "A20260043229", "204", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "205", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20210219605
