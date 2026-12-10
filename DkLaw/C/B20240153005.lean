import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20200135029
import DkLaw.D.A20250033129

namespace DkLaw.C.B20240153005
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200135029", "10", 0⟩, ⟨"§ 2, stk. 1", "A20200135029", "31", 1⟩, ⟨"§ 2, stk. 2", "A20200135029", "31", 4⟩, ⟨"§ 2, stk. 3", "A20200135029", "31", 5⟩, ⟨"§ 10, stk. 3", "A20200135029", "3", 4⟩, ⟨"§ 22, stk. 1", "A20200135029", "35", 1⟩, ⟨"§ 22, stk. 1", "A20200135029", "35", 2⟩, ⟨"§ 22, stk. 1", "A20200135029", "35", 3⟩, ⟨"§ 22, stk. 1", "A20200135029", "35", 4⟩, ⟨"Indledning (hjemmel)", "A20200135029", "33", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "34", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "37", 5⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200135029 § 37, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20250033129", "7", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20240153005
