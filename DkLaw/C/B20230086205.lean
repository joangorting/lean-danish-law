import DkLaw.Basic
import DkLaw.D.A20230101029
import DkLaw.D.A20240057229
import DkLaw.D.A20260045329

namespace DkLaw.C.B20230086205
open DkLaw

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20230101029", "3", 1⟩, ⟨"§ 1, stk. 4", "A20230101029", "4", 0⟩, ⟨"§ 2", "A20230101029", "2", 1⟩, ⟨"§ 2", "A20230101029", "2", 2⟩, ⟨"§ 5", "A20230101029", "2", 1⟩, ⟨"§ 7, stk. 1", "A20230101029", "14", 1⟩, ⟨"§ 7, stk. 4", "A20230101029", "16", 6⟩, ⟨"§ 8, stk. 1", "A20230101029", "15", 2⟩, ⟨"§ 11, stk. 1", "A20230101029", "25", 2⟩, ⟨"§ 11, stk. 2", "A20230101029", "25", 2⟩, ⟨"§ 11, stk. 3", "A20230101029", "25", 1⟩, ⟨"§ 11, stk. 5", "A20230101029", "10", 1⟩, ⟨"§ 11, stk. 6", "A20230101029", "10", 1⟩, ⟨"§ 12", "A20230101029", "28", 1⟩, ⟨"§ 12", "A20230101029", "30", 1⟩, ⟨"§ 12", "A20230101029", "34", 0⟩, ⟨"§ 12", "A20230101029", "38", 4⟩, ⟨"§ 12", "A20230101029", "42", 4⟩, ⟨"§ 12", "A20230101029", "42", 5⟩, ⟨"§ 12", "A20230101029", "43", 0⟩, ⟨"§ 12", "A20230101029", "44", 1⟩, ⟨"§ 12", "A20230101029", "45", 0⟩, ⟨"§ 13", "A20230101029", "6", 4⟩, ⟨"§ 13", "A20230101029", "6", 5⟩, ⟨"§ 13", "A20230101029", "24", 5⟩, ⟨"§ 13", "A20230101029", "6", 6⟩, ⟨"§ 13", "A20230101029", "6", 8⟩, ⟨"Indledning (hjemmel)", "A20230101029", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230101029", "3", 9⟩, ⟨"Indledning (hjemmel)", "A20230101029", "3", 10⟩, ⟨"Indledning (hjemmel)", "A20230101029", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20230101029", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20230101029", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20230101029", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20230101029", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20230101029", "30", 3⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240057229", "40", 0⟩, ⟨"§ 6, stk. 1", "A20240057229", "51 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "51 a", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 15", "A20260045329", "10", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.B20230086205
