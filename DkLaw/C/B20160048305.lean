import DkLaw.Basic
import DkLaw.D.A20050074029
import DkLaw.D.A20130021329
import DkLaw.D.A20200011730

namespace DkLaw.C.B20160048305
open DkLaw

def extRefs_A20050074029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20050074029", "2", 2⟩, ⟨"§ 3, stk. 1", "A20050074029", "3", 3⟩, ⟨"§ 3, stk. 1", "A20050074029", "6", 0⟩, ⟨"§ 3, stk. 1", "A20050074029", "10", 1⟩, ⟨"§ 3, stk. 1", "A20050074029", "10", 3⟩, ⟨"§ 3, stk. 1", "A20050074029", "10", 4⟩, ⟨"§ 3, stk. 2", "A20050074029", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20050074029", "12 b", 0⟩]
def expectedExtFaults_A20050074029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20050074029 § 12 b", "missing_para"⟩]
theorem ext_verified_A20050074029_0 : checkExtParaRefsTo DkLaw.D.A20050074029.law extRefs_A20050074029_0 = expectedExtFaults_A20050074029_0 := by decide +kernel

def extRefs_A20130021329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20130021329", "46", 0⟩, ⟨"§ 2, stk. 1", "A20130021329", "49", 3⟩, ⟨"§ 2, stk. 1", "A20130021329", "49", 4⟩, ⟨"§ 2, stk. 1", "A20130021329", "54", 1⟩, ⟨"§ 2, stk. 1", "A20130021329", "54 a", 1⟩, ⟨"§ 2, stk. 1", "A20130021329", "54 d", 1⟩, ⟨"§ 2, stk. 1", "A20130021329", "56", 2⟩, ⟨"§ 2, stk. 1", "A20130021329", "57", 1⟩, ⟨"§ 2, stk. 1", "A20130021329", "57", 2⟩, ⟨"§ 2, stk. 1", "A20130021329", "60 c", 1⟩, ⟨"§ 2, stk. 1", "A20130021329", "60 c", 2⟩, ⟨"Indledning (hjemmel)", "A20130021329", "54", 7⟩]
def expectedExtFaults_A20130021329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20130021329 § 54, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20130021329_0 : checkExtParaRefsTo DkLaw.D.A20130021329.law extRefs_A20130021329_0 = expectedExtFaults_A20130021329_0 := by decide +kernel

def extRefs_A20200011730_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20200011730", "18 h", 4⟩]
def expectedExtFaults_A20200011730_0 : List ParaFault := [⟨"§ 1, stk. 3", "A20200011730 § 18 h", "missing_para"⟩]
theorem ext_verified_A20200011730_0 : checkExtParaRefsTo DkLaw.D.A20200011730.law extRefs_A20200011730_0 = expectedExtFaults_A20200011730_0 := by decide +kernel

end DkLaw.C.B20160048305
