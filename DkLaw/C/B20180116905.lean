import DkLaw.Basic
import DkLaw.D.A20140057929
import DkLaw.D.A20170078629
import DkLaw.D.A20260062429

namespace DkLaw.C.B20180116905
open DkLaw

def extRefs_A20140057929_0 : List ExtParaRef := [⟨"§ 24", "A20140057929", "5 a", 0⟩]
def expectedExtFaults_A20140057929_0 : List ParaFault := []
theorem ext_verified_A20140057929_0 : checkExtParaRefsTo DkLaw.D.A20140057929.law extRefs_A20140057929_0 = expectedExtFaults_A20140057929_0 := by decide +kernel

def extRefs_A20170078629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170078629", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20170078629", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20170078629", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20170078629", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20170078629", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20170078629", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20170078629", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20170078629", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20170078629", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20170078629", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170078629", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20170078629", "16 a", 3⟩, ⟨"Indledning (hjemmel)", "A20170078629", "18 a", 0⟩]
def expectedExtFaults_A20170078629_0 : List ParaFault := []
theorem ext_verified_A20170078629_0 : checkExtParaRefsTo DkLaw.D.A20170078629.law extRefs_A20170078629_0 = expectedExtFaults_A20170078629_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260062429", "56", 4⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20180116905
