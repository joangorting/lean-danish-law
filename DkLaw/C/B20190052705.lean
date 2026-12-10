import DkLaw.Basic
import DkLaw.D.A20140057929
import DkLaw.D.A20180081029
import DkLaw.D.A20260036629
import DkLaw.D.A20260062429
import DkLaw.D.B20200091105

namespace DkLaw.C.B20190052705
open DkLaw

def extRefs_A20140057929_0 : List ExtParaRef := [⟨"§ 27", "A20140057929", "5 a", 0⟩]
def expectedExtFaults_A20140057929_0 : List ParaFault := []
theorem ext_verified_A20140057929_0 : checkExtParaRefsTo DkLaw.D.A20140057929.law extRefs_A20140057929_0 = expectedExtFaults_A20140057929_0 := by decide +kernel

def extRefs_A20180081029_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20180081029", "65", 3⟩, ⟨"Indledning (hjemmel)", "A20180081029", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20180081029", "4", 2⟩]
def expectedExtFaults_A20180081029_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20180081029 § 65", "missing_para"⟩]
theorem ext_verified_A20180081029_0 : checkExtParaRefsTo DkLaw.D.A20180081029.law extRefs_A20180081029_0 = expectedExtFaults_A20180081029_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20260036629", "47 a", 0⟩, ⟨"§ 10, stk. 2", "A20260036629", "46", 8⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 1", "A20260062429", "65", 2⟩, ⟨"§ 1", "A20260062429", "65", 3⟩, ⟨"§ 1", "A20260062429", "65", 4⟩, ⟨"§ 18, stk. 1", "A20260062429", "49", 3⟩, ⟨"§ 18, stk. 1", "A20260062429", "49", 5⟩, ⟨"§ 18, stk. 1", "A20260062429", "50", 1⟩, ⟨"§ 18, stk. 1", "A20260062429", "50", 3⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_B20200091105_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "B20200091105", "4", 0⟩]
def expectedExtFaults_B20200091105_0 : List ParaFault := []
theorem ext_verified_B20200091105_0 : checkExtParaRefsTo DkLaw.D.B20200091105.law extRefs_B20200091105_0 = expectedExtFaults_B20200091105_0 := by decide +kernel

end DkLaw.C.B20190052705
