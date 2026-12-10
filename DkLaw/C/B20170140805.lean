import DkLaw.Basic
import DkLaw.D.A20160011229
import DkLaw.D.A20210032929
import DkLaw.D.A20260011829

namespace DkLaw.C.B20170140805
open DkLaw

def extRefs_A20160011229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20160011229", "3", 0⟩, ⟨"§ 1, stk. 2", "A20160011229", "4", 0⟩, ⟨"§ 2, stk. 1", "A20160011229", "1", 0⟩, ⟨"§ 2, stk. 1", "A20160011229", "5", 0⟩, ⟨"§ 3", "A20160011229", "14", 1⟩, ⟨"§ 3", "A20160011229", "14", 2⟩, ⟨"§ 4, stk. 1", "A20160011229", "6", 1⟩, ⟨"§ 6, stk. 1", "A20160011229", "7", 1⟩, ⟨"§ 8", "A20160011229", "14", 1⟩, ⟨"§ 9, stk. 3", "A20160011229", "7", 3⟩, ⟨"§ 23, stk. 2", "A20160011229", "15", 0⟩, ⟨"§ 24, stk. 1", "A20160011229", "9", 0⟩, ⟨"§ 24, stk. 2", "A20160011229", "9", 0⟩, ⟨"§ 27, stk. 1", "A20160011229", "3", 0⟩, ⟨"§ 27, stk. 1", "A20160011229", "4", 0⟩, ⟨"§ 27, stk. 1", "A20160011229", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20160011229", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20160011229", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20160011229", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20160011229", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20160011229", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20160011229", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20160011229", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20160011229", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20160011229", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20160011229", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20160011229", "21", 2⟩]
def expectedExtFaults_A20160011229_0 : List ParaFault := []
theorem ext_verified_A20160011229_0 : checkExtParaRefsTo DkLaw.D.A20160011229.law extRefs_A20160011229_0 = expectedExtFaults_A20160011229_0 := by decide +kernel

def extRefs_A20210032929_0 : List ExtParaRef := [⟨"§ 13", "A20210032929", "2", 0⟩, ⟨"§ 13", "A20210032929", "3 b", 0⟩]
def expectedExtFaults_A20210032929_0 : List ParaFault := [⟨"§ 13", "A20210032929 § 2", "repealed_para"⟩]
theorem ext_verified_A20210032929_0 : checkExtParaRefsTo DkLaw.D.A20210032929.law extRefs_A20210032929_0 = expectedExtFaults_A20210032929_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20260011829", "68", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20170140805
