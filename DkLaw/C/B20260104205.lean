import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240103129
import DkLaw.D.A20250128629

namespace DkLaw.C.B20260104205
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20240103129", "43 f", 4⟩, ⟨"§ 17, stk. 2", "A20240103129", "43 f", 5⟩, ⟨"§ 17, stk. 2", "A20240103129", "43 g", 4⟩, ⟨"§ 17, stk. 2", "A20240103129", "43 g", 5⟩, ⟨"§ 18, stk. 1", "A20240103129", "43 j", 2⟩, ⟨"§ 18, stk. 2", "A20240103129", "43 j", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50 a", 9⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250128629", "35 g", 0⟩, ⟨"§ 2", "A20250128629", "2", 1⟩, ⟨"§ 3, stk. 2", "A20250128629", "35 g", 8⟩, ⟨"§ 3, stk. 3", "A20250128629", "35 g", 8⟩, ⟨"§ 5, stk. 1", "A20250128629", "35 g", 5⟩, ⟨"§ 5, stk. 2", "A20250128629", "35 g", 6⟩, ⟨"§ 7, stk. 1", "A20250128629", "35 g", 5⟩, ⟨"§ 7, stk. 2", "A20250128629", "35 g", 5⟩, ⟨"§ 7, stk. 2", "A20250128629", "35 d", 3⟩, ⟨"§ 8, stk. 1", "A20250128629", "35 g", 6⟩, ⟨"§ 8, stk. 2", "A20250128629", "35 g", 6⟩, ⟨"§ 8, stk. 2", "A20250128629", "35 d", 3⟩, ⟨"§ 8, stk. 3", "A20250128629", "35 g", 11⟩, ⟨"§ 9, stk. 1", "A20250128629", "35 g", 7⟩, ⟨"§ 9, stk. 2", "A20250128629", "35 d", 3⟩, ⟨"§ 9, stk. 3", "A20250128629", "35 g", 11⟩, ⟨"§ 10, stk. 1", "A20250128629", "35 g", 5⟩, ⟨"§ 10, stk. 1", "A20250128629", "35 g", 6⟩, ⟨"§ 10, stk. 1", "A20250128629", "35 g", 7⟩, ⟨"§ 10, stk. 1", "A20250128629", "35 h", 0⟩, ⟨"§ 11, stk. 7", "A20250128629", "35 g", 0⟩, ⟨"§ 13, stk. 2", "A20250128629", "35 g", 0⟩, ⟨"§ 16", "A20250128629", "35 g", 0⟩, ⟨"§ 17, stk. 1", "A20250128629", "35 i", 0⟩, ⟨"§ 17, stk. 2", "A20250128629", "35 g", 7⟩, ⟨"§ 17, stk. 3", "A20250128629", "35 g", 6⟩, ⟨"§ 18, stk. 1", "A20250128629", "35 g", 1⟩, ⟨"§ 18, stk. 1", "A20250128629", "35 g", 2⟩, ⟨"§ 20, stk. 3", "A20250128629", "35 g", 0⟩, ⟨"§ 21, stk. 4", "A20250128629", "35 g", 1⟩, ⟨"§ 24, stk. 1", "A20250128629", "51", 1⟩, ⟨"§ 24, stk. 1", "A20250128629", "51", 2⟩, ⟨"§ 24, stk. 2", "A20250128629", "51", 4⟩, ⟨"§ 26, stk. 10", "A20250128629", "35 g", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 5⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 7⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 8⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 9⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 10⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 e", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 f", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 g", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "44 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "52", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20260104205
