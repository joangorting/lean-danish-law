import DkLaw.Basic
import DkLaw.D.A20200088130
import DkLaw.D.A20230038629
import DkLaw.D.A20250150029

namespace DkLaw.C.B20200093905
open DkLaw

def extRefs_A20200088130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200088130", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20200088130", "11", 2⟩]
def expectedExtFaults_A20200088130_0 : List ParaFault := []
theorem ext_verified_A20200088130_0 : checkExtParaRefsTo DkLaw.D.A20200088130.law extRefs_A20200088130_0 = expectedExtFaults_A20200088130_0 := by decide +kernel

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20230038629", "6", 2⟩, ⟨"§ 25", "A20230038629", "7", 1⟩, ⟨"§ 26, stk. 2", "A20230038629", "7", 2⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 40, stk. 3", "A20250150029", "7 f", 4⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 40, stk. 3", "A20250150029 § 7 f, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20200093905
