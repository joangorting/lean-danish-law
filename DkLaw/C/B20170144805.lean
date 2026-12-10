import DkLaw.Basic
import DkLaw.D.A20020117529
import DkLaw.D.A20140043329
import DkLaw.D.A20200014529

namespace DkLaw.C.B20170144805
open DkLaw

def extRefs_A20020117529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20020117529", "2", 1⟩, ⟨"§ 1, stk. 3", "A20020117529", "2", 3⟩, ⟨"§ 2, stk. 1", "A20020117529", "3", 1⟩, ⟨"§ 12, stk. 5", "A20020117529", "4", 2⟩, ⟨"§ 21, stk. 1", "A20020117529", "4 b", 0⟩, ⟨"§ 23, stk. 1", "A20020117529", "6", 2⟩, ⟨"§ 24, stk. 1", "A20020117529", "7", 1⟩, ⟨"§ 25, stk. 1", "A20020117529", "8", 0⟩, ⟨"§ 29", "A20020117529", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20020117529", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20020117529", "4 a", 2⟩, ⟨"Indledning (hjemmel)", "A20020117529", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20020117529", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20020117529", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20020117529", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20020117529", "9", 2⟩]
def expectedExtFaults_A20020117529_0 : List ParaFault := [⟨"§ 21, stk. 1", "A20020117529 § 4 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20020117529 § 4 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20020117529 § 8, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20020117529_0 : checkExtParaRefsTo DkLaw.D.A20020117529.law extRefs_A20020117529_0 = expectedExtFaults_A20020117529_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "16", 5⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200014529", "37", 4⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

end DkLaw.C.B20170144805
